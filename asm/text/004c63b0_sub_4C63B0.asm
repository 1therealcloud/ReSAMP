.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _d2fxModels:byte
extern _sub_4C4C20:near
extern unk_aae948:byte
public _sub_4C63B0
public loc_4c63c0
public loc_4c63cb
.text segment byte public use32 'CODE'
_sub_4C63B0:
push esi
mov dword ptr ds:[_d2fxModels], 0
mov esi, offset _ZN10CModelInfo16ms_modelInfoPtrsE
loc_4c63c0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4c63cb
call near ptr _sub_4C4C20
loc_4c63cb:
add esi, 4
cmp esi, offset unk_aae948
jl short loc_4c63c0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
