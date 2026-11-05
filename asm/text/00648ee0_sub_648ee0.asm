.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
public sub_648ee0
public loc_648f24
public loc_648f36
public loc_648f38
.text segment byte public use32 'CODE'
sub_648ee0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
mov byte ptr [eax + 8], 1
mov dword ptr [eax + 0Ch], 0
je short loc_648f38
mov edx, dword ptr [ecx + 0590h]
test edx, edx
jne short loc_648f38
push esi
mov esi, dword ptr [eax + 014h]
push edi
lea edi, [ecx + 05A0h]
push esi
mov ecx, edi
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_648f24
push esi
mov ecx, edi
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_648f36
loc_648f24:
push esi
mov ecx, edi
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
inc eax
push eax
push esi
mov ecx, edi
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_648f36:
pop edi
pop esi
loc_648f38:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
