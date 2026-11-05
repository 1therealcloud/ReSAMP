.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV18CTaskComplexFacial:byte
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
public _ZN18CTaskComplexFacialC2Ev
.text segment byte public use32 'CODE'
_ZN18CTaskComplexFacialC2Ev:
push ecx
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
or eax, 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV18CTaskComplexFacial
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 018h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 046h
setg al
mov byte ptr [esi + 0Ch], al
xor al, al
mov byte ptr [esi + 0Dh], al
mov byte ptr [esi + 0Eh], al
mov eax, esi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
