# THE HOLLOW CODE - a Makinso horror adventure
command line (
  output = "========================================"
)
set(hp, 5)
line()
say("T H E   H O L L O W   C O D E")
line()
say("3:00 AM. Your PC turns itself on.")
ask(name, "Something types: WHO ARE YOU?")
say("HELLO {name}. YOU ARE INSIDE NOW.")
say("The only way out is to CODE. Type commands exactly.")
goto(cellar)

scene(cellar) (
  line()
  say("The cellar is black. Something breathes behind you.")
  say("LESSON: say() makes words appear. Speak, so it knows you are not prey.")
  say("Type:  say("go away")")
  ask(c, ">")
  if(c == "say("go away")") (
    say("The words glow on the wall. The breathing stops.")
    ask(k, "[press Enter]")
    goto(hall)
  )
  if(c != "say("go away")") (
    add(hp, -1)
    say("WRONG. Cold hands grab you. HP left: {hp}")
    if(hp < 1) (
      goto(lose)
    )
    goto(cellar)
  )
)

scene(hall) (
  line()
  say("A dead lamp hangs in the hallway. Scratching comes closer.")
  say("LESSON: set() stores a value. Set light to 1.")
  say("Type:  set(light, 1)")
  ask(c, ">")
  if(c == "set(light, 1)") (
    say("Light! Long fingers pull back into the dark.")
    ask(k, "[press Enter]")
    goto(nursery)
  )
  if(c != "set(light, 1)") (
    add(hp, -1)
    say("WRONG. Cold hands grab you. HP left: {hp}")
    if(hp < 1) (
      goto(lose)
    )
    goto(hall)
  )
)

scene(nursery) (
  line()
  say("A doll with no face sits in a tiny chair.")
  say("LESSON: ask() asks a question and saves the answer. Ask it, saving into who.")
  say("Type:  ask(who, "Who are you?")")
  ask(c, ">")
  if(c == "ask(who, "Who are you?")") (
    say("The doll whispers: I was the last player.")
    ask(k, "[press Enter]")
    goto(mirror)
  )
  if(c != "ask(who, "Who are you?")") (
    add(hp, -1)
    say("WRONG. Cold hands grab you. HP left: {hp}")
    if(hp < 1) (
      goto(lose)
    )
    goto(nursery)
  )
)

scene(mirror) (
  line()
  say("Your reflection smiles. You are not smiling.")
  say("LESSON: if() runs code only when something is true. Check if light is 1.")
  say("Type:  if(light == "1") (")
  ask(c, ">")
  if(c == "if(light == "1") (") (
    say("The mirror cracks. The thing inside screams.")
    ask(k, "[press Enter]")
    goto(attic)
  )
  if(c != "if(light == "1") (") (
    add(hp, -1)
    say("WRONG. Cold hands grab you. HP left: {hp}")
    if(hp < 1) (
      goto(lose)
    )
    goto(mirror)
  )
)

scene(attic) (
  line()
  say("The Hollow One waits in the attic.")
  say("LESSON: Make your own command. Type the first line of a command called banish.")
  say("Type:  command banish (")
  ask(c, ">")
  if(c == "command banish (") (
    say("The floor shakes. The spell has a name now.")
    ask(k, "[press Enter]")
    goto(spell)
  )
  if(c != "command banish (") (
    add(hp, -1)
    say("WRONG. Cold hands grab you. HP left: {hp}")
    if(hp < 1) (
      goto(lose)
    )
    goto(attic)
  )
)

scene(spell) (
  line()
  say("It crawls toward you. Your command does nothing yet!")
  say("LESSON: A command needs something it does. Give it the output: BEGONE")
  say("Type:  output = "BEGONE"")
  ask(c, ">")
  if(c == "output = "BEGONE"") (
    say("You close it with )  and run banish()")
    ask(k, "[press Enter]")
    goto(end)
  )
  if(c != "output = "BEGONE"") (
    add(hp, -1)
    say("WRONG. Cold hands grab you. HP left: {hp}")
    if(hp < 1) (
      goto(lose)
    )
    goto(spell)
  )
)

scene(end) (
  line()
  say("BEGONE! The Hollow One folds into static and is gone.")
  say("Your screen says: WELL CODED, {name}.")
  say("You learned: say, set, ask, if, command, output.")
  say("...then the PC types on its own: see you tomorrow.")
  stop()
)

scene(lose) (
  say("The screen goes black. {name} is part of the code now. GAME OVER.")
  stop()
)
