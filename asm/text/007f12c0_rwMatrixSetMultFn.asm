.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatrixMultiply:near
extern _RwEngineInstance:byte
extern unk_c979bc:byte
public __rwMatrixSetMultFn
public loc_7f12d9
.text segment byte public use32 'CODE'
__rwMatrixSetMultFn:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c979bc]
mov ecx, dword ptr ds:[_RwEngineInstance]
test eax, eax
jne short loc_7f12d9
mov eax, offset _MatrixMultiply
loc_7f12d9:
mov dword ptr [edx + ecx*1 + 8], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
