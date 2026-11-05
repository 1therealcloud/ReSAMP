.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ChunkIsComplex
public loc_7ed1f3
public loc_7ed1f9
public loc_7ed1fc
.text segment byte public use32 'CODE'
_ChunkIsComplex:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax]
dec eax
cmp eax, 019h
db 077h,0Dh ; ja 0x7ed1f9
db 0FFh,024h,085h,0FCh,0D1h,07Eh,00h ; jmp dword ptr [eax*4 + 0x7ed1fc]
loc_7ed1f3:
mov eax, 1
ret
loc_7ed1f9:
xor eax, eax
ret
loc_7ed1fc:
dd offset loc_7ed1f9
db 0F9h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h
db 0F3h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h
db 0F3h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h
db 0F3h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h
db 0F3h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h,0F3h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h
db 0F9h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h,0F9h,0D1h,07Eh,00h
db 0F3h,0D1h,07Eh,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
