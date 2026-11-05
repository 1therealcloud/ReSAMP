.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern loc_69257c:near
extern loc_69258e:near
extern loc_692591:near
public nullsub_102
public loc_6925a0
public loc_6925b0
.text segment byte public use32 'CODE'
nullsub_102:
ret
mov edi, edi
loc_6925a0:
dd offset loc_69257c
dd offset loc_692591
dd offset loc_69258e
dd offset nullsub_102
loc_6925b0:
db 00h,01h,02h,01h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
