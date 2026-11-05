.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CMessages13BriefMessagesE:byte
extern unk_c1a58c:byte
extern unk_c1a998:byte
public _ZN9CMessages4InitEv
public loc_69ee10
public loc_69ee15
public loc_69ee30
public loc_69ee45
.text segment byte public use32 'CODE'
_ZN9CMessages4InitEv:
push esi
mov eax, offset unk_c1a998
mov esi, 7
xor edx, edx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69ee10:
mov ecx, 4
loc_69ee15:
mov dword ptr [eax - 028h], edx
mov dword ptr [eax], edx
add eax, 030h
dec ecx
jne short loc_69ee15
dec esi
jne short loc_69ee10
mov eax, offset _ZN9CMessages13BriefMessagesE
mov ecx, 8
pop esi
mov edi, edi
loc_69ee30:
mov dword ptr [eax - 028h], edx
mov dword ptr [eax], edx
add eax, 030h
dec ecx
jne short loc_69ee30
mov eax, offset unk_c1a58c
mov ecx, 014h
loc_69ee45:
mov dword ptr [eax - 01Ch], edx
mov dword ptr [eax], edx
add eax, 020h
dec ecx
jne short loc_69ee45
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
