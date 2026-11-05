.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
public _Z15FindPlayerCoorsi
public loc_56e021
public loc_56e03e
public loc_56e060
public loc_56e065
public loc_56e071
public loc_56e074
.text segment byte public use32 'CODE'
_Z15FindPlayerCoorsi:
mov eax, dword ptr [esp + 8]
xor edx, edx
cmp eax, edx
jge short loc_56e021
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
loc_56e021:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
cmp eax, edx
jne short loc_56e03e
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
ret
loc_56e03e:
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push esi
je short loc_56e065
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, edx
je short loc_56e065
mov eax, dword ptr [ecx + 014h]
cmp eax, edx
je short loc_56e060
lea ecx, [eax + 030h]
jmp short loc_56e074
loc_56e060:
add ecx, 4
jmp short loc_56e074
loc_56e065:
mov ecx, dword ptr [eax + 014h]
cmp ecx, edx
je short loc_56e071
add ecx, 030h
jmp short loc_56e074
loc_56e071:
lea ecx, [eax + 4]
loc_56e074:
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
