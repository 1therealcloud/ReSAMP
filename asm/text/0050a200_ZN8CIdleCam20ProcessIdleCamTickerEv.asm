.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
public _ZN8CIdleCam20ProcessIdleCamTickerEv
public loc_50a23c
.text segment byte public use32 'CODE'
_ZN8CIdleCam20ProcessIdleCamTickerEv:
push esi
push 0
mov esi, ecx
call near ptr _ZN4CPad6GetPadEi
mov ecx, dword ptr [esi + 090h]
mov edx, dword ptr [eax + 0120h]
add esp, 4
cmp ecx, edx
jne short loc_50a23c
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr [esi + 094h], eax
pop esi
ret
loc_50a23c:
push 0
call near ptr _ZN4CPad6GetPadEi
mov edx, dword ptr [eax + 0120h]
add esp, 4
mov dword ptr [esi + 090h], edx
mov dword ptr [esi + 094h], 0
pop esi
ret
db 090h,090h
.text ends
end
