"""The code behind tools/owl, the command that wraps the contribution loop.

tools/owl is the one entry point; this package holds everything it runs, using the
Python standard library only. CI imports the same modules, so a contributor's
`owl check` and the trusted verdict apply the same rules.
"""

MINIMUM_PYTHON = (3, 11)
