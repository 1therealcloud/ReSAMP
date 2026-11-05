.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
extern unk_a49963:byte
extern unk_a49968:byte
public _ZN16CStreamedScripts22ReadStreamedScriptDataEv
public loc_47078f
public loc_47079b
public loc_4707b2
public loc_4707b7
public loc_4707d3
public loc_4707d6
public loc_4707ff
public loc_470805
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts22ReadStreamedScriptDataEv:
sub esp, 018h
mov eax, dword ptr ds:[unk_a49963]
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [eax + unk_a49963]
mov esi, dword ptr [ecx + unk_a49963]
add esi, offset unk_a49968
mov edx, dword ptr [esi]
add esi, 8
cmp word ptr [edi + 0A44h], 0
mov dword ptr [edi + 0A40h], edx
mov dword ptr [esp + 8], 0
jbe short loc_4707ff
push ebx
push ebp
lea ecx, [ecx]
loc_47078f:
lea eax, [esp + 014h]
mov edx, 014h
lea esp, [esp]
loc_47079b:
mov cl, byte ptr [esi]
inc esi
mov byte ptr [eax], cl
inc eax
dec edx
jne short loc_47079b
xor ebx, ebx
cmp word ptr [edi + 0A44h], bx
jbe short loc_4707d3
lea ebp, [edi + 8]
loc_4707b2:
lea eax, [esp + 014h]
push eax
loc_4707b7:
push ebp
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_470805
movzx ecx, word ptr [edi + 0A44h]
inc ebx
add ebp, 020h
cmp ebx, ecx
jl short loc_4707b2
loc_4707d3:
or eax, 0FFFFFFFFh
loc_4707d6:
mov ecx, dword ptr [esi + 4]
add esi, 4
shl eax, 5
add eax, edi
mov dword ptr [eax + 01Ch], ecx
mov ecx, dword ptr [esp + 010h]
add esi, 4
mov word ptr [eax + 6], cx
inc ecx
cmp cx, word ptr [edi + 0A44h]
mov dword ptr [esp + 010h], ecx
jb short loc_47078f
pop ebp
pop ebx
loc_4707ff:
pop edi
pop esi
add esp, 018h
ret
loc_470805:
mov eax, ebx
jmp short loc_4707d6
push edi
jmp short loc_4707b7
cmpsb
db 0A3h,090h,090h
.text ends
end
