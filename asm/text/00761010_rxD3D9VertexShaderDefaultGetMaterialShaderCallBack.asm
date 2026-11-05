.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpD3D9GetVertexShader:near
public __rxD3D9VertexShaderDefaultGetMaterialShaderCallBack
.text segment byte public use32 'CODE'
__rxD3D9VertexShaderDefaultGetMaterialShaderCallBack:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push eax
push ecx
call near ptr __rpD3D9GetVertexShader
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
