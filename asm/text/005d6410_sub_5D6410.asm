.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AmbientSaturated:byte
extern _RwD3D9SetRenderState:near
extern __rwD3D9LightDirectionalEnable:near
extern __rwD3D9LightsEnable:near
extern pAmbient:byte
extern pDirect:byte
extern unk_8e241c:byte
extern unk_8e2420:byte
extern unk_8e2424:byte
public _sub_5D6410
public loc_5d645e
.text segment byte public use32 'CODE'
_sub_5D6410:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
test byte ptr [ecx + 8], 020h
je short loc_5d645e
mov eax, dword ptr ds:[pAmbient]
mov edx, dword ptr [eax + 018h]
mov dword ptr ds:[_AmbientSaturated], edx
mov ecx, dword ptr [eax + 01Ch]
mov dword ptr ds:[unk_8e241c], ecx
mov edx, dword ptr [eax + 020h]
mov eax, dword ptr ds:[pDirect]
push eax
mov dword ptr ds:[unk_8e2420], edx
mov dword ptr ds:[unk_8e2424], 03F800000h
call near ptr __rwD3D9LightDirectionalEnable
push 1
push eax
call near ptr __rwD3D9LightsEnable
add esp, 0Ch
ret
loc_5d645e:
push 1
push 0
call near ptr __rwD3D9LightsEnable
push 0
push 08Bh
call near ptr _RwD3D9SetRenderState
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
