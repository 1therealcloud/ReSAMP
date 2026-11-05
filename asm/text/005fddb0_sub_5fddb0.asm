.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtQuatRotate:near
extern _radToDeg:byte
extern unk_8d232c:byte
extern unk_8d2344:byte
public sub_5fddb0
public loc_5fddd4
public loc_5fddd6
.text segment byte public use32 'CODE'
sub_5fddb0:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [eax + 010h]
mov al, byte ptr [esp + 014h]
test al, al
push edi
mov edi, dword ptr [esp + 014h]
fld dword ptr [edi]
mov ebx, ecx
fmul dword ptr ds:[_radToDeg]
je short loc_5fddd4
push 1
jmp short loc_5fddd6
loc_5fddd4:
push 0
loc_5fddd6:
push ecx
fstp dword ptr [esp]
push offset unk_8d232c
push esi
call near ptr _RtQuatRotate
fld dword ptr [edi + 4]
add esp, 010h
push 1
fmul dword ptr ds:[_radToDeg]
push ecx
fstp dword ptr [esp]
push offset unk_8d2344
push esi
call near ptr _RtQuatRotate
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 0470h]
add esp, 010h
pop edi
or ecx, 04000h
pop esi
mov dword ptr [eax + 0470h], ecx
pop ebx
ret 0Ch
db 090h
.text ends
end
