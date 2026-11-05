.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c98938:byte
public _RwD3D9SetSamplerState
public loc_7fc3fc
.text segment byte public use32 'CODE'
_RwD3D9SetSamplerState:
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
lea eax, [ecx*8]
sub eax, ecx
lea edx, [esi + eax*2]
mov eax, dword ptr [esp + 014h]
cmp dword ptr [edx*4 + unk_c98938], eax
je short loc_7fc3fc
mov dword ptr [edx*4 + unk_c98938], eax
mov edx, dword ptr ds:[__RwD3DDevice]
push eax
push esi
mov edi, dword ptr [edx]
push ecx
push edx
call dword ptr [edi + 0114h]
loc_7fc3fc:
pop edi
pop esi
ret
db 090h
.text ends
end
