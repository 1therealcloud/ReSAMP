.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern __ftol2:near
extern __vt__CTask_870244:byte
extern _rand:near
extern unk_858b14:byte
extern unk_859000:byte
public CTask_870244__constructor
.text segment byte public use32 'CODE'
CTask_870244__constructor:
push ecx
push esi
mov esi, ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
push 03E4CCCCDh
push 1
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, esi
push eax
push 4
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], offset __vt__CTask_870244
mov dword ptr [esi + 02Ch], 0
mov byte ptr [esi + 030h], 1
mov eax, esi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
