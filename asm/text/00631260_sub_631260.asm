.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _rand:near
extern unk_858c20:byte
extern unk_858c7c:byte
extern unk_858cc8:byte
public sub_631260
public loc_631293
public loc_6312a2
public loc_6312d6
.text segment byte public use32 'CODE'
sub_631260:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 01Ch], 1
mov al, byte ptr [esi + 8]
test al, al
push 043800000h
je short loc_631293
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + 018h]
push 0136h
push 035h
push eax
jmp short loc_6312a2
loc_631293:
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 018h]
push 096h
push 0
push edx
loc_6312a2:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
test eax, eax
mov dword ptr [esi + 010h], eax
je short loc_6312d6
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
mov eax, dword ptr [esi + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858cc8]
fadd dword ptr ds:[unk_858c20]
fstp dword ptr [eax + 024h]
loc_6312d6:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
