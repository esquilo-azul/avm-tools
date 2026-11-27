# frozen_string_literal: true

module Avm
  module Tools
    class Runner
      class Source < ::Avm::Sources::Runner
        class Sub
          class Add
            runner_with :help do
              arg_opt '-b', '--branch', 'Branch.'
              pos_arg :application_id, optional: true
            end

            def run
              start_banner
              source_sub.add(application, parsed.branch)
              success "Sub[#{source_sub.sub_path}] added"
            end

            protected

            # @return [Avm::Applications::Base]
            def application
              ::Avm::Registry.applications.detect(application_id)
            end

            # @return [String]
            def application_id
              parsed.application_id.presence || source_sub.sub_path.basename.to_path
            end

            # @return [void]
            def start_banner
              infov 'Sub path', source_sub.sub_path
              infov 'Application ID', application_id
            end
          end
        end
      end
    end
  end
end
