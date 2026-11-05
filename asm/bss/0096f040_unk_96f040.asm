.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unk_96f040
public unk_96f044
public unk_96f048
public ThePaths
public unk_96f854
public unk_96f954
public unk_96f974
public unk_96fa94
public unk_96fb94
public unk_96fcb4
public unk_96fdd4
public unk_96fdf4
public unk_970114
public unk_972cd0
_BSS segment byte public use32 'BSS'
unk_96f040:
db 4 dup (?)
unk_96f044:
db 4 dup (?)
unk_96f048:
db 8 dup (?)
ThePaths:
db 2052 dup (?)
unk_96f854:
db 256 dup (?)
unk_96f954:
db 32 dup (?)
unk_96f974:
db 288 dup (?)
unk_96fa94:
db 256 dup (?)
unk_96fb94:
db 288 dup (?)
unk_96fcb4:
db 288 dup (?)
unk_96fdd4:
db 32 dup (?)
unk_96fdf4:
db 800 dup (?)
unk_970114:
db 11196 dup (?)
unk_972cd0:
db 20000 dup (?)
_BSS ends
end
