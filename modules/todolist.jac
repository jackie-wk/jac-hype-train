# A simple To-Do List in Jaclang

node Task {
    has title : string;
    has done : bool = false;
}


walker todo_list {
    can  add_task(title : string) {
        # spawn here -->   Task(title=title);
        report("Task added: " + title);
    }

    def view_tasks {
        with t = here.out_nodes {
            if t::Task {
                report("- " + t.title + (t.done ? " [✔]" : " [ ]"));
            }
        }
    }

    can mark_done(string title) {
        with t = here.out_nodes {
            if t::Task and t.title == title {
                t.done = true;
                report("Marked done: " + title);
            }
        }
    }
}

with entry {
    spawn -> todo_list;
    todo_list.add_task("Finish homework");
    todo_list.add_task("Read Jaclang docs");
    todo_list.view_tasks;
    todo_list.mark_done("Finish homework");
    todo_list.view_tasks;
}
