

#let _navy_blue = rgb("#001f8f")

#let _big_bullets = false
#let _bullets = true
#let _lines = true
#let _top_line = false
#let _left_titles = false
#let _date_parens = false
#let _line_above = true
#let _centered_header = false
#let _no_links = false
#let _base_font_size = 7.879pt
#let _density = 0.75
#let _diff = 1.2
#let _use_link_symbol = true
#let _use_link_symbol_for_header = false
#let _block_body_indentation = 3
#let _dark_mode = false

#let _black = rgb("#151515")
#let _darkmode_white = rgb("#eee")



#let _link_color = if _dark_mode {
  rgb("#f983f9")
} else {
  _navy_blue
}

#let _block_title_color = if _dark_mode {
  _darkmode_white
} else {
  _black
}
#let _page_background = if _dark_mode {
  _black
} else {
  white
}

#let _text_color = if _dark_mode {
  _darkmode_white
} else {
  _black
}

#set page(
  margin: (
    top: 1cm,
    bottom: 1cm,
    left: 1cm,
    right: 1cm
  ),
  fill: _page_background
)

#let _link_symbol = [
  ~#box(
    image(
      "assets/link.png",
      width: .75em,
      height: .75em,
    ),
    baseline: .1em,
  )
]

#set text(
  _text_color,
  font: "Liberation Serif",
  _base_font_size,
)
#set par(
  leading: _base_font_size * _density,
  spacing: _base_font_size * _density
)
#let _item_font_size = _base_font_size * _diff
#let _block_header_font_size = _item_font_size * _diff

#let _date(_content) = {
  if _date_parens and _content != [] {
    [~(#_content)]
  } else {
    h(1fr)
    _content
  }
}

#let _true_link(_content, _subcontent, _url, _time) = {
  [
    #link(_url)[
      #text(_link_color)[
        *#_content*
        #emph(_subcontent)
        #if _use_link_symbol {
          _link_symbol
        }
      ]
    ]
  ]
  _date(_time)
}

#let _nolink(_content, _subcontent, _time) = {
  [*#_content* #emph(_subcontent)]
  _date(_time)
}

#let _link(_content, _subcontent, _url, _time) = {
  if _no_links {
    _nolink(_content, _subcontent, _time)
  } else {
    _true_link(_content, _subcontent, _url, _time)
  }
}

//ITEMS
#let _item_bullets(_title, _contents) = {
  if _bullets and _big_bullets {
    list(
      text(
        size: _item_font_size,
        _title
      ),
      indent: 0pt,
    )
  } else {
    text(size: _item_font_size, _title)
  }
  for _one_subitem in _contents {
    list(_one_subitem, indent: _base_font_size)
  }
  if _contents.len() == 0 and not _big_bullets {
    v(0pt)
  }
}

#let _subitem_no_bullets(_content) = {
  [#h(10pt) #_content]
}

#let _item_no_bullets(_title, _contents) = {
  text(size: _item_font_size, _title)
  if _contents.len() != 0 {
    v(0pt)
  }
  _contents.map(_subitem_no_bullets).join(v(0pt))
}

#let _item(_title, _contents) = {
  if _bullets {
    _item_bullets(_title, _contents)
  } else {
    _item_no_bullets(_title, _contents)
  }
}

//BLOCK

#let _block_left_title(_title, _items, _join) = {
  grid(columns: (1fr, 6fr),
    smallcaps(
      text(
        _block_title_color,
        size: _block_header_font_size,
        weight: "bold",
        _title,
      )
    ),
    block(
      inset: (top: _block_body_indentation/ 2 * _base_font_size),
      _items.join(_join)
    )
  )
}

#let _block_top_title(_title, _items, _join) = {
  if _lines and _line_above {
    line(length: 100%, stroke: 0.5pt + _text_color)
  }
  smallcaps(
    text(
      _block_title_color,
      size: _block_header_font_size,
      weight: "bold",
      _title,
    )
  )
  if _lines {
    if not _line_above {
      line(length: 100%, stroke: 0.5pt + _text_color)
    }
  } else {
    v(_base_font_size * _density)
  }
  block(
      inset: (left: _block_body_indentation * _base_font_size),
      _items.join(_join)
  )
}

#let _block(_title, _items) = {
  if _left_titles {
    _block_left_title(_title, _items, v(0pt))
  } else {
    _block_top_title(_title, _items, v(0pt))
  }
}

//RESUME

#let _all_blocks_no_lines(_blocks) = {
  if _blocks.len() != 0 and _top_line and not _line_above {
    line(length: 100%, stroke: 1pt + _text_color)
  }
  if _blocks.len() != 0 and _left_titles {v(_base_font_size * _density)}
  if _left_titles {
      _blocks.join(v(_base_font_size * _density))
  } else {
    _blocks.join(v(_base_font_size * _density))
  }
}

#let _all_blocks_lines(_blocks) = {
  if _blocks.len() != 0 and _top_line and not _line_above  {
    line(length: 100%, stroke: 1pt + _text_color)
  }
  if _left_titles {
    _blocks.join(line(length: 100%, stroke: 0.2pt + _text_color))
  } else {
    _blocks.join(v(_base_font_size * _density))
  }
}

#let _true_header_link(_ghlink) = {
  link("https://github.com/" + _ghlink)[
    #text(_link_color)[
      *github.com/#_ghlink*
      #if _use_link_symbol_for_header {
        _link_symbol
      }
    ]
  ]
}

#let _no_header_link(_ghlink) = {
  link("https://github.com/" + _ghlink)[
    *github.com/#_ghlink*
    #if _use_link_symbol_for_header {
      _link_symbol
    }
  ]
}

#let _header_link(_ghlink) = {
  if _no_links {
    _no_header_link(_ghlink)
  } else {
    _true_header_link(_ghlink)
  }
}

#let _resume(_name, _ghlink, _email, _phone, _blocks) = {  
  if _centered_header {
    align(center)[#smallcaps[#text(size: 18pt)[*#_name*]]]
    columns(3)[
      #align(left)[#_email]
      #colbreak()
      #align(center)[
        #_header_link(_ghlink)
      ]
      #colbreak()
      #align(right)[#_phone]
    ]
  } else {
    grid(columns: (1fr, 1fr),
      smallcaps[#text(size: 32pt)[*#_name*]],
      smallcaps[
        #h(1fr) #_header_link(_ghlink)\
        #h(1fr) #_email\
        #h(1fr) #_phone
      ]
    )
  }
  
  if _lines {
    _all_blocks_lines(_blocks) 
  } else {
    _all_blocks_no_lines(_blocks) 
  }
}

#_resume(
  [Edward Stanford],
  "edwardstanford7",
  [edwardstanford7\@gmail.com],
  [801-651-4982],
  (
    _block([Education],
      (
        _item(
          _nolink(
            [M.S. Computer Science],
            [University of Utah],
            [2025–2026]
          ),
          ()
        ),
        _item(
          _nolink(
            [B.S. Computer Science, Mathematics Minor],
            [University of Utah],
            [2021–2025]
          ),
          ()
        ),
        _item(
          _nolink(
            [Certificate in Data Science],
            [University of Utah],
            [2021–2025]
          ),
          ()
        ),
        _item(
          _nolink(
            [Dean's List; recipient of multiple merit-based scholarships],
            [University of Utah],
            [2021–2025]
          ),
          ()
        ),
      )
    ),
    _block([Experience],
      (
        _item(
          _nolink(
            [Teaching Assistant],
            [University of Utah],
            [Aug 2023 – Dec 2026],
          ),
          (
            [Supported over 375 students by managing Piazza discussions, grading
          assignments, and providing detailed feedback on student submissions.],
            [Led labs and help hours for Computer Systems, Software Practice II, and Object-Oriented Programming.],
          )
        ),
        _item(
          _nolink(
            [GREAT Summer Camp Instructor (4th-6th Grade)],
            [University of Utah],
            [Jun – Jul 2024]
          ),
          (
            [Taught robotics concepts to elementary students with hands-on
          activities.],
            [Supervised a structured learning environment for children.],
          )
        ),
      )
    ),
     _block([Featured Projects],
      (
        _item(
          _link(
        [Goldshelf Ranking Platform],
        [TypeScript],
        "https://goldshelf.net",
        [2024–Present]
          ),
          (
        [Built a web app where users create categories, review entries, and rank them by comparing pairs.],
        [Used binary search to place new entries within an existing ranking. Deployed the app on Cloudflare with D1 for reviews and R2 for images.],
          )
      ),
        _item(
          _link(
        [JPL Compiler],
        [C++, Rust],
        "https://github.com/EdwardStanford7/CS4470-Rust",
        [Spring 2025]
          ),
          (
        [Built a compiler that translates JPL source programs into executable code.],
        [Implemented the lexer and parser, checked types and variable scope, and optimized code during compilation.],
          )
        ),
         _item(
          _link(
            [Technical Coding Challenges],
            [C++, Rust, Python],
            "https://github.com/EdwardStanford7/TechnicalCoding",
            [2020–2026],
          ),
          (
            [Solved algorithm problems from Kattis and Advent of Code, including graph traversal, dynamic programming, and geometry.],
            [Wrote solutions for three Advent of Code events using C++ in 2020, Rust in 2025, and Python in 2026.],
          )
        ),
      )
        ),
        _block([Independent and Course Projects],
        (
        _item(
          _link([Panda3D Fuzz Testing], [AFL++], "https://github.com/EdwardStanford7/Fuzz-Panda3d", [Spring 2026]),
          (
            [Tested how the Panda3D game engine reads 3D models by feeding its Egg file reader automatically modified inputs.],
            [Built the Egg test harness as part of a team that reported four engine crashes to Panda3D maintainers.],
          )
        ),
        _item(
          _nolink(
        [Full Stack Photo Sharing App (Capstone Project) - BeThere],
        [C\#, React],
        [Fall 2024 – Spring 2025]
          ),
          (
        [Developed a backend server with a modular REST API to handle photo uploads, user management, and clustering based on geolocation data.],
        [Integrated PostgreSQL for robust data storage with LINQ, and built access control linking users to clusters for selective album visibility by location.],
          )
        ),
        _item(
          _link([MLIR Sign Analysis], [C++], "https://github.com/EdwardStanford7/mlir-analysis-pass", [Fall 2026]),
          (
            [Built a compiler analysis that predicts whether an integer can be positive, negative, or zero without running the program.],
            [Added checks to test programs that compare those predictions with the values computed at runtime.],
          )
        ),
        _item(
          _link([Verified Game AI], [Dafny], "https://github.com/EdwardStanford7/Verified-Game-AI", [Spring 2026]),
          (
            [Built a pathfinder for a 2D game where characters must see their targets before pursuing them.],
            [Used Dafny to prove that the paths characters follow stay on open cells in the game grid.],
          )
        ),
        _item(
          _link([3D Scene Renderer/Editor], [Rust], "https://github.com/tnuha/Metal-Garden", [Spring 2026]),
          (
            [Helped build an interactive 3D scene editor in Rust for comparing how different shading techniques render the same objects.],
            [Added controls to switch shadow modes and adjust ambient light while viewing the scene.],
          )
        ),
        _item(
          _nolink(
        [Snake Network Game],
        [C\#],
        [Fall 2022]
          ),
          (
        [Built a networked snake game with distinct server and client implementations.],
        [Managed multiplayer functionality with real-time synchronization.], 
          )
        ),
        _item(
          _nolink(
        [Circuit Simulator QT Application],
        [C++],
        [Spring 2023]
          ),
          (
        [Designed an educational circuit-logic game with an intuitive, interactive UI and user-customizable gates.],
        [Implemented save functionality using JSON for persistent user data.],
          )
        ),
        _item(
          _link(
        [Path of Memories Gamejam],
        [C\# with Unity],
        "https://github.com/EdwardStanford7/Path-of-Memories",
        [Winter 2023]
          ),
          (
        [Built a 2D platformer featuring a robust dialogue system, player progression tracking, and character-driven interactions/level design.],
        [Added diverse player abilities including wall climbing, double jumping, and dashing.],
          )
        ),
        _item(
          _nolink([Sprite Editor], [C++, Qt], [Spring 2023]),
          (
            [Built a desktop editor for drawing sprites and editing their colors.],
            [Added support for multiple image formats so users could export their artwork.],
          )
        ),
        _item(
          _nolink([Learning Management System], [C\#, .NET, MariaDB], [Spring 2023]),
          (
            [Built a web application where users could sign in and manage courses.],
            [Connected the course management interface to a .NET backend that stored course records in MariaDB.],
          )
        ),
      )
    ),
        _block([Technology],
      (
        _item(
          _nolink(
        [Experienced],
        [],
        []
          ),
          (
        [C++, Rust, C, C\#, SQL, VSCode, Qt, Docker, Linux, MacOS],
          )
        ),
        _item(
          _nolink(
        [Proficient],
        [],
        []
          ),
          (
        [Python, Java, Latex, Typst, R, Git, MS Visual Studio, MS Office, XCode],
          )
        ),
      )
        ),
      )
    )
