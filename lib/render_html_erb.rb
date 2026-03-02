require "erb"

module RenderHtmlErb 
  def render_html_template(file_path, **locals)
    processed_path = process_file_path(file_path)
    file_content = File.read(processed_path)
    template = ERB.new(file_content)
    bind = binding
    locals.each do |k,v|
      bind.local_variable_set(k, v)
    end
    template.result(bind)
  end

  private 
  def process_file_path(file_path)
    file_path.gsub(".html.erb", "") + (".html.erb")
  end
end