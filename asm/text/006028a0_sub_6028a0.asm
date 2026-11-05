.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _rand:near
public sub_6028a0
public loc_6028e3
public loc_6028f2
public loc_6028f6
public loc_602927
public loc_602934
public loc_602956
public loc_602958
.text segment byte public use32 'CODE'
sub_6028a0:
sub esp, 8
push ebx
push esi
mov esi, ecx
test byte ptr [esi + 012Ch], 4
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 0Ch], ecx
je short loc_6028e3
mov al, byte ptr [esi + 0154h]
cmp al, 0FFh
je short loc_6028e3
movsx eax, al
lea eax, [eax + eax*2]
mov edx, dword ptr [esi + eax*4 + 8]
test edx, edx
lea eax, [esi + eax*4]
je short loc_6028e3
mov edx, dword ptr [eax]
movzx edx, word ptr [esi + edx*2 + 07Eh]
add edx, dword ptr [eax + 4]
cmp ecx, edx
jb short loc_602958
loc_6028e3:
push ebp
xor ebp, ebp
push edi
mov dword ptr [esp + 010h], ebp
or ebx, 0FFFFFFFFh
mov edi, esi
jmp short loc_6028f6
loc_6028f2:
mov ecx, dword ptr [esp + 014h]
loc_6028f6:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_602934
mov eax, dword ptr [edi]
movzx edx, word ptr [esi + eax*2 + 07Eh]
add edx, dword ptr [edi + 4]
cmp ecx, edx
jae short loc_602934
movzx eax, byte ptr [eax + esi*1 + 060h]
cmp eax, dword ptr [esp + 010h]
jg short loc_602927
call near ptr _rand
and eax, 0FFFFh
cmp eax, 080h
jge short loc_602934
loc_602927:
mov ecx, dword ptr [edi]
movzx edx, byte ptr [ecx + esi*1 + 060h]
mov dword ptr [esp + 010h], edx
mov ebx, ebp
loc_602934:
inc ebp
add edi, 0Ch
cmp ebp, 8
jl short loc_6028f2
cmp ebx, -1
pop edi
mov byte ptr [esi + 0154h], bl
pop ebp
je short loc_602956
lea eax, [ebx + ebx*2]
lea eax, [esi + eax*4]
pop esi
pop ebx
add esp, 8
ret
loc_602956:
xor eax, eax
loc_602958:
pop esi
pop ebx
add esp, 8
ret
db 090h,090h
.text ends
end
