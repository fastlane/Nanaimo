# frozen_string_literal: true

module Nanaimo
  class Writer
    # Transforms native ruby objects or Plist objects into their ASCII Plist
    # string representation, formatted as Xcode writes Xcode projects.
    #
    class PBXProjWriter < Writer
      ISA = String.new('isa', '')
      private_constant :ISA
      ONE_LINE_LISTS = %w[attributesByRelativePath platformFiltersByRelativePath].freeze
      private_constant :ONE_LINE_LISTS

      def initialize(plist, **args)
        super(plist, **args)
        @objects_section = false
        @known_isa_value = nil
        @known_isa = nil
      end

      private

      def write_dictionary(object)
        n = @newlines
        value = value_for(object)
        isa = @known_isa_value.equal?(value) ? @known_isa : isa_for(value)
        @newlines = false if flat_isa?(isa)
        if @objects_section
          @objects_section = false
          write_objects_section(value)
        else
          write_dictionary_start
          sorted_keys(value, key_can_be_isa: true).each do |k|
            write_dictionary_key_value_pair(k, value[k])
          end
          write_dictionary_end
        end
      ensure
        @newlines = n
      end

      def write_objects_section(objects)
        write_dictionary_start
        keys_by_isa = {}
        objects.each do |k, v|
          isa = isa_for(v)
          (keys_by_isa[isa] ||= []) << k
        end
        keys_by_isa.each do |isa, keys|
          write_newline
          output << '/* Begin ' << isa.to_s << ' section */'
          write_newline
          sort_keys!(keys).each do |k|
            v = objects[k]
            @known_isa_value = value_for(v)
            @known_isa = isa
            write_dictionary_key_value_pair(k, v)
          end
          @known_isa_value = @known_isa = nil
          output << '/* End ' << isa.to_s << ' section */'
          write_newline
        end
        write_dictionary_end
      end

      def write_dictionary_key_value_pair(k, v)
        # since the objects section is always at the top-level,
        # we can avoid checking if we're starting the 'objects'
        # section if we're further "indented" (aka deeper) in the project
        @objects_section = true if @indent == 1 && value_for(k) == 'objects'

        flat = @flat_lists
        # Xcode writes line breaks and tabs in this value as they are.
        @raw_line_breaks = value_for(k) == 'productSettingsXML' if indent == 3
        # Xcode writes the lists in these dictionaries on one line from objectVersion 77, and on several lines before.
        @flat_lists = ONE_LINE_LISTS.include?(value_for(k)) && (object_version || 0) >= 77 if indent == 3
        super
      ensure
        @flat_lists = flat
        @raw_line_breaks = false
      end

      def write_quoted_string(object)
        return super unless @raw_line_breaks
        output << '"' << value_for(object).gsub(/[^\n\t]+/) { |s| Unicode.quotify_string(s) } << '"'
      end

      def write_array(object)
        n = newlines
        @newlines = false if @flat_lists
        super
      ensure
        @newlines = n
      end

      # Sorts keys by their string value, with `isa` first when
      # `key_can_be_isa` is set.
      def sorted_keys(hash, key_can_be_isa: true)
        keys = sort_keys!(hash.keys)
        if key_can_be_isa && (index = keys.index('isa')) && index.positive?
          keys.unshift(keys.delete_at(index))
        end
        keys
      end

      def sort_keys!(keys)
        # Plain strings sort fastest natively; Nanaimo::Object#<=> would give
        # the same order, but through a Ruby-level comparison.
        if keys.first.is_a?(Nanaimo::Object)
          keys.sort_by! { |k| k.is_a?(Nanaimo::Object) ? k.value : k }
        else
          keys.sort!
        end
      end

      def isa_for(dictionary)
        dictionary = value_for(dictionary)
        return unless dictionary.is_a?(Hash)
        if isa = dictionary['isa']
          value_for(isa)
        elsif isa = dictionary[ISA]
          value_for(isa)
        end
      end

      def flat_isa?(isa)
        case isa
        when 'PBXBuildFile', 'PBXFileReference'
          true
        when 'PBXFileSystemSynchronizedRootGroup'
          # Xcode writes these on one line in projects below objectVersion 77, and on several lines from 77.
          version = object_version
          !version.nil? && version < 77
        else
          false
        end
      end

      def object_version
        return @object_version if defined?(@object_version)
        root = value_for(@plist.root_object)
        entry = root.find { |k, _v| value_for(k) == 'objectVersion' } if root.is_a?(Hash)
        version = entry && value_for(entry.last).to_s
        @object_version = version =~ /\A\d+\z/ ? version.to_i : nil
      end
    end
  end
end
