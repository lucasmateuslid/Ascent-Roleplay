local database = dbConnect("sqllite", "database.db")

function getBankMoney(source, type)
  if source then
    if getElementType(source) == "player" then
      local dados = getElementData(source, "Yammy.bankDados")
      if dados and type then
        if type == "dinheiro" then
          return tonumber(dados["AMOUNT"] or 0)

        elseif type == multa then
          return tonumber(dados["PENALLY"] or 0)
        end
      end
    end
  end
end