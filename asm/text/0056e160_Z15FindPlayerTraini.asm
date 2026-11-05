.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
public _Z15FindPlayerTraini
public loc_56e171
public loc_56e17a
public loc_56e1aa
public loc_56e1ce
public loc_56e1d0
public loc_56e1e0
public loc_56e203
.text segment byte public use32 'CODE'
_Z15FindPlayerTraini:
mov eax, dword ptr [esp + 4]
test eax, eax
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
jge short loc_56e171
movzx eax, dl
loc_56e171:
test eax, eax
mov ecx, eax
jge short loc_56e17a
movzx ecx, dl
loc_56e17a:
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
test ecx, ecx
push edi
je short loc_56e203
test dword ptr [ecx + 046Ch], 0100h
je short loc_56e203
mov edi, dword ptr [ecx + 058Ch]
test edi, edi
je short loc_56e203
test eax, eax
mov ecx, eax
jge short loc_56e1aa
movzx ecx, dl
loc_56e1aa:
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
test ecx, ecx
je short loc_56e1ce
test dword ptr [ecx + 046Ch], 0100h
je short loc_56e1ce
mov ecx, dword ptr [ecx + 058Ch]
jmp short loc_56e1d0
loc_56e1ce:
xor ecx, ecx
loc_56e1d0:
cmp dword ptr [ecx + 0590h], 6
jne short loc_56e203
test eax, eax
jge short loc_56e1e0
movzx eax, dl
loc_56e1e0:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
test eax, eax
je short loc_56e203
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_56e203
mov eax, dword ptr [eax + 058Ch]
pop edi
ret
loc_56e203:
xor eax, eax
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
