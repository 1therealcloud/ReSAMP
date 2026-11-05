.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9CullModeConvTable:byte
extern unk_c98b40:byte
extern unk_c99280:byte
extern unk_c99284:byte
extern unk_c9a4f0:byte
extern unk_c9a5ec:byte
public _rwD3D9RenderStateCullMode
public loc_7fed42
public loc_7fed48
.text segment byte public use32 'CODE'
_rwD3D9RenderStateCullMode:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4f0]
cmp ecx, eax
je short loc_7fed48
mov eax, dword ptr [ecx*4 + __RwD3D9CullModeConvTable]
mov dword ptr ds:[unk_c99280], eax
mov eax, dword ptr ds:[unk_c99284]
test eax, eax
jne short loc_7fed42
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99284], 1
mov dword ptr [eax*4 + unk_c98b40], 016h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fed42:
mov dword ptr ds:[unk_c9a4f0], ecx
loc_7fed48:
mov eax, 1
ret
db 090h,090h
.text ends
end
