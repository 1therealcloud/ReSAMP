.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeleteVertexDeclaration:near
extern unk_c980e0:byte
extern unk_c980e8:byte
extern unk_c980f0:byte
extern unk_c980f4:byte
public __rwD3D9Im2DRenderClose
public loc_7fb60c
public loc_7fb62e
public loc_7fb647
.text segment byte public use32 'CODE'
__rwD3D9Im2DRenderClose:
mov eax, dword ptr ds:[unk_c980f4]
test eax, eax
je short loc_7fb60c
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr ds:[unk_c980f4], 0
loc_7fb60c:
mov eax, dword ptr ds:[unk_c980e0]
test eax, eax
je short loc_7fb62e
mov eax, dword ptr ds:[unk_c980e8]
test eax, eax
je short loc_7fb62e
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr ds:[unk_c980e8], 0
loc_7fb62e:
mov eax, dword ptr ds:[unk_c980f0]
test eax, eax
je short loc_7fb647
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
mov dword ptr ds:[unk_c980f0], 0
loc_7fb647:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
