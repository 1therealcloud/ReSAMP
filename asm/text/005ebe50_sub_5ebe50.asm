.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb740:near
public sub_5ebe50
public loc_5ebe68
public loc_5ebe7a
public loc_5ebe89
public loc_5ebe9b
public loc_5ebead
public loc_5ebebf
public loc_5ebed1
public loc_5ebee3
public loc_5ebef5
public loc_5ebf0a
public loc_5ebf1f
public loc_5ebf24
.text segment byte public use32 'CODE'
sub_5ebe50:
mov eax, dword ptr [esp + 4]
movzx edx, byte ptr [eax + 034h]
cmp edx, 9
db 0Fh,087h,0BEh,00h,00h,00h ; ja 0x5ebf1f
db 0FFh,024h,095h,024h,0BFh,05Eh,00h ; jmp dword ptr [edx*4 + 0x5ebf24]
loc_5ebe68:
lea edx, [ecx + 010h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebe7a:
mov edx, dword ptr [esp + 8]
push ecx
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebe89:
lea edx, [ecx + 020h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebe9b:
lea edx, [ecx + 030h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebead:
lea edx, [ecx + 040h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebebf:
lea edx, [ecx + 050h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebed1:
lea edx, [ecx + 060h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebee3:
lea edx, [ecx + 070h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebef5:
lea edx, [ecx + 080h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebf0a:
lea edx, [ecx + 090h]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb740
ret 8
loc_5ebf1f:
xor eax, eax
ret 8
loc_5ebf24:
dd offset loc_5ebe68
db 07Ah,0BEh,05Eh,00h,089h,0BEh,05Eh,00h,09Bh,0BEh,05Eh,00h,0ADh,0BEh,05Eh,00h
db 0BFh,0BEh,05Eh,00h,0D1h,0BEh,05Eh,00h,0E3h,0BEh,05Eh,00h,0F5h,0BEh,05Eh,00h
db 0Ah,0BFh,05Eh,00h,090h,090h,090h,090h
.text ends
end
