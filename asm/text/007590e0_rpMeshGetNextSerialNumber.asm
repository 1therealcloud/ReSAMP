.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9b8c0:byte
public __rpMeshGetNextSerialNumber
.text segment byte public use32 'CODE'
__rpMeshGetNextSerialNumber:
mov ecx, dword ptr ds:[unk_c9b8c0]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
mov ax, word ptr [ecx + edx*1]
lea esi, [eax + 1]
mov word ptr [ecx + edx*1], si
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
