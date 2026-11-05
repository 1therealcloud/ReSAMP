.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN6CGangs4GangE:byte
public _ZN6CGangs4LoadEv
public loc_5d3aa0
.text segment byte public use32 'CODE'
_ZN6CGangs4LoadEv:
push esi
push edi
mov esi, offset _ZN6CGangs4GangE
mov edi, 0Ah
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d3aa0:
push 010h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 010h
dec edi
jne short loc_5d3aa0
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
