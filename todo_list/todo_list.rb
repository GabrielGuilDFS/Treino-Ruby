tasks = []

loop do
    puts "---------Gerenciador de tarefas-----------"
    puts "[1] - Adicionar tarefas a lista"
    puts "[2] - Listar tarefas"
    puts "[3] - Excluir tarefas"
    puts "[4] - Sair"
    puts "------------Escolha uma opcão-------------"

    option = gets.chomp.to_i

    case option
    
    when 1
        print "Digite uma terefa: "
        task = gets.chomp
        tasks << task
        puts "tarefa adicionada"
    
    when 2
        puts "----Lista de Tarefas----"
        if tasks.empty?
            puts"Sem tarefas"
        else
            tasks.each_with_index do |t,i|
                puts"#{i+1}. #{t}"
            end
        end
    
    when 3
        print "Digite o numero da tarefa para remover:"
        remover = gets.chomp.to_i-1
        if tasks[remover]
            tasks.delete_at(remover)
            puts "Tarefa removida"
        else
            puts "erro: Tarefa não existe"
        end

    when 4
        puts "voce saiu..."
        break
    
    else
        puts "opcão invalida"
    end
end
