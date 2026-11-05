.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV28CTaskComplexUseScriptedBrain:byte
public _ZN28CTaskComplexUseScriptedBrainC2EPKc
public loc_6358d2
.text segment byte public use32 'CODE'
_ZN28CTaskComplexUseScriptedBrainC2EPKc:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
lea edx, [esi + 0Dh]
mov dword ptr [esi], offset _ZTV28CTaskComplexUseScriptedBrain
mov byte ptr [esi + 0Ch], 0
mov dword ptr [esi + 018h], 0
sub edx, eax
loc_6358d2:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_6358d2
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
