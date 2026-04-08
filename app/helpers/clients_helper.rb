module ClientsHelper
  def format_cpf_cnpj(document)
    return "" if document.blank?

    clean_doc = document.to_s.gsub(/\D/, "")

    if clean_doc.length == 11
      clean_doc.gsub(/(\d{3})(\d{3})(\d{3})(\d{2})/, '\1.\2.\3-\4')
    elsif clean_doc.length == 14
      clean_doc.gsub(/(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})/, '\1.\2.\3/\4-\5')
    else
      document
    end
  end

  def format_phone(phone)
    return "" if phone.blank?

    clean_phone = phone.to_s.gsub(/\D/, "")

    if clean_phone.length == 11
      clean_phone.gsub(/(\d{2})(\d{5})(\d{4})/, '(\1) \2-\3')
    elsif clean_phone.length == 10
      clean_phone.gsub(/(\d{2})(\d{4})(\d{4})/, '(\1) \2-\3')
    else
      phone
    end
  end

  def name_initials(full_name)
    return "" if full_name.blank?

    parts = full_name.strip.split
    if parts.length == 1

      parts.first[0, 2].upcase
    else

      "#{parts.first[0]}#{parts.last[0]}".upcase
    end
  end
end
