.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_5EB5F0:near
public _sub_5EBA30
public loc_5eba48
public loc_5eba52
public loc_5eba5f
public loc_5eba6c
public loc_5eba79
public loc_5eba86
public loc_5eba93
public loc_5ebaa0
public loc_5ebaad
public loc_5ebabd
public loc_5ebacd
public loc_5ebad4
.text segment byte public use32 'CODE'
_sub_5EBA30:
mov eax, dword ptr [esp + 4]
movzx edx, byte ptr [eax + 034h]
cmp edx, 9
db 0Fh,087h,08Ch,00h,00h,00h ; ja 0x5ebacd
db 0FFh,024h,095h,0D4h,0BAh,05Eh,00h ; jmp dword ptr [edx*4 + 0x5ebad4]
loc_5eba48:
push ecx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5eba52:
lea edx, [ecx + 010h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5eba5f:
lea edx, [ecx + 020h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5eba6c:
lea edx, [ecx + 030h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5eba79:
lea edx, [ecx + 040h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5eba86:
lea edx, [ecx + 050h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5eba93:
lea edx, [ecx + 060h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5ebaa0:
lea edx, [ecx + 070h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5ebaad:
lea edx, [ecx + 080h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5ebabd:
lea edx, [ecx + 090h]
push edx
push eax
call near ptr _sub_5EB5F0
ret 4
loc_5ebacd:
xor al, al
ret 4
db 08Bh,0FFh
loc_5ebad4:
dd offset loc_5eba52
db 048h,0BAh,05Eh,00h,05Fh,0BAh,05Eh,00h,06Ch,0BAh,05Eh,00h,079h,0BAh,05Eh,00h
db 086h,0BAh,05Eh,00h,093h,0BAh,05Eh,00h,0A0h,0BAh,05Eh,00h,0ADh,0BAh,05Eh,00h
db 0BDh,0BAh,05Eh,00h,090h,090h,090h,090h
.text ends
end
