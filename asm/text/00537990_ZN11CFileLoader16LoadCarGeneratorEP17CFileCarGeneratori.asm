.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarGenerator8SwitchOnEv:near
extern _ZN17CTheCarGenerators17CarGeneratorArrayE:byte
extern _ZN17CTheCarGenerators18CreateCarGeneratorEffffisshhhtthh:near
extern _radToDeg:byte
public _ZN11CFileLoader16LoadCarGeneratorEP17CFileCarGeneratori
public loc_537a0f
.text segment byte public use32 'CODE'
_ZN11CFileLoader16LoadCarGeneratorEP17CFileCarGeneratori:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 01Ch]
fld dword ptr [eax + 0Ch]
xor edx, edx
mov dl, cl
fmul dword ptr ds:[_radToDeg]
and ecx, 0FFFFFF01h
and edx, 0FFFFFF02h
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
xor edx, edx
mov dx, word ptr [eax + 02Ch]
push edx
xor edx, edx
mov dx, word ptr [eax + 028h]
push edx
xor edx, edx
mov dl, byte ptr [eax + 024h]
push edx
xor edx, edx
mov dl, byte ptr [eax + 020h]
push edx
push ecx
xor ecx, ecx
mov cx, word ptr [eax + 018h]
xor edx, edx
mov dx, word ptr [eax + 014h]
push ecx
mov ecx, dword ptr [eax + 010h]
push edx
mov edx, dword ptr [eax + 8]
push ecx
push ecx
mov ecx, dword ptr [eax + 4]
fstp dword ptr [esp]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN17CTheCarGenerators18CreateCarGeneratorEffffisshhhtthh
add esp, 038h
test eax, eax
jl short loc_537a0f
movzx ecx, ax
shl ecx, 5
add ecx, offset _ZN17CTheCarGenerators17CarGeneratorArrayE
jmp near ptr _ZN13CCarGenerator8SwitchOnEv
loc_537a0f:
ret
.text ends
end
