.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern loc_69257c:near
public nullsub_102
public loc_6925a0
public loc_6925b0
.text segment byte public use32 'CODE'
nullsub_102:
ret
db 08Bh,0FFh
loc_6925a0:
dd offset loc_69257c
db 091h,025h,069h,00h,08Eh,025h,069h,00h,09Dh,025h,069h,00h
loc_6925b0:
db 00h,01h,02h,01h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
