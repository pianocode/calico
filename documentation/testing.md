# Testing Your Game

## Why do I need a server?

If you open your game's `index.html` by double-clicking it, it won't load your story. For security reasons, browsers don't let a page opened that way read other files, such as your `.ink` file.

A local server gets around this. It's a small program that hands your game's files to your browser, and only runs while you're testing. You won't need it once your game is uploaded to a website like itch.io.

If you'd rather not use a terminal, [Catmint](https://elliotherriman.itch.io/catmint) does this job for you.

## Starting a server

These steps use Python. To check that you have it, open a terminal and run `python3 --version` (on Windows, `py --version`). If you don't, you can get it from [python.org](https://www.python.org/downloads/).

1. In your terminal, go to your game's folder: the one that contains `index.html`. For example:

    ```sh
    cd "templates/Calico [Template]"
    ```

    Keep the quotation marks if the folder's name has spaces or brackets in it.

2. Start the server.

    On macOS or Linux:

    ```sh
    python3 -m http.server 8000 --bind 127.0.0.1
    ```

    On Windows:

    ```sh
    py -m http.server 8000 --bind 127.0.0.1
    ```

3. Open [http://localhost:8000](http://localhost:8000) in your browser.

4. When you're done, go back to the terminal and press `Ctrl+C`.

`--bind 127.0.0.1` means only your own computer can see the server.

## Making changes

Calico compiles your `.ink` file in the browser, so there's nothing to build. Save your changes and reload the page. You can leave the server running.

If you rename `story.ink`, remember to change the file name in `new Story("story.ink")` too. In the template, that's in `project.js`.

If you're working in a copy of this repository, make your own copy of a template folder and put it outside `templates/`. Running the build script replaces `calico.js`, `ink.js` and the `patches` folder in every template.

## If something goes wrong

**The page is blank.** Open your browser's developer console. Errors in your ink or your Javascript will show up there.

**You still see the old version after reloading.** Your browser may be using a saved copy of your files. Force a reload with `Ctrl+Shift+R` (`Cmd+Shift+R` on macOS), or `Cmd+Option+R` in Safari.

**The story starts partway through.** Games that use the autosave patch, such as the Winter sample, remember where you were. Open the address in a new tab to start from the beginning.

**The terminal says "Address already in use".** Something else is using that port. Swap `8000` for another number, such as `8001`, both in the command and in the address.

**There's no sound.** Browsers block audio until the player has interacted with the page, so make sure there's a choice to click before your first `#play` tag.
