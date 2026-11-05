.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __EH_prolog
public loc_825da5
.text segment byte public use32 'CODE'
__EH_prolog:
push -1
push eax
mov eax, dword ptr fs:[0]
push eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], esp
mov dword ptr [esp + 0Ch], ebp
lea ebp, [esp + 0Ch]
push eax
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0BAh,0EAh,037h
db 08Eh,00h
loc_825da5:
db 0E9h,027h,0B7h,00h,00h,0BAh,0Ah,038h,08Eh,00h,0EBh,0F4h,0BAh,02Ah,038h,08Eh
db 00h,0EBh,0EDh
.text ends
end
