.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _c_dfDIJoystick2:byte
extern unk_c17054:byte
extern unk_c92468:byte
public _diPadEnum
public loc_747037
public loc_74703f
public loc_747070
public loc_747079
public loc_7470ac
.text segment byte public use32 'CODE'
_diPadEnum:
mov ecx, dword ptr ds:[unk_c92468]
mov eax, dword ptr ds:[unk_c17054]
push esi
xor esi, esi
test ecx, ecx
jne short loc_747037
lea esi, [eax + 020h]
jmp short loc_74703f
loc_747037:
cmp ecx, 1
jne short loc_74703f
lea esi, [eax + 024h]
loc_74703f:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [eax]
push 0
push esi
add edx, 4
push edx
push eax
call dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_747070
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push offset _c_dfDIJoystick2
push eax
call dword ptr [ecx + 02Ch]
test eax, eax
je short loc_747079
mov esi, dword ptr [esi]
mov edx, dword ptr [esi]
push esi
call dword ptr [edx + 8]
loc_747070:
mov eax, 1
pop esi
ret 8
loc_747079:
mov eax, dword ptr ds:[unk_c92468]
mov edx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [edx]
inc eax
push 6
mov dword ptr ds:[unk_c92468], eax
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 034h]
test eax, eax
je short loc_7470ac
mov esi, dword ptr [esi]
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 8]
mov eax, 1
pop esi
ret 8
loc_7470ac:
mov ecx, dword ptr ds:[unk_c92468]
xor eax, eax
cmp ecx, 2
setne al
pop esi
ret 8
db 090h,090h
.text ends
end
