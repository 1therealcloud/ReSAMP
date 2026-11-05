.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _rand:near
public _ZN10CStreaming33PossiblyStreamCarOutAfterCreationEi
public loc_40ba94
.text segment byte public use32 'CODE'
_ZN10CStreaming33PossiblyStreamCarOutAfterCreationEi:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [eax + 04Eh], 1
je short loc_40ba94
call near ptr _rand
test al, 1
je short loc_40ba94
push esi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_40ba94:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
