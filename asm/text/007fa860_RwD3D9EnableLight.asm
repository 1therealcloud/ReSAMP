.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
extern __RwD3DDevice:byte
public _RwD3D9EnableLight
public loc_7fa8a7
.text segment byte public use32 'CODE'
_RwD3D9EnableLight:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[MaxNumLights]
cmp ecx, eax
push esi
jge short loc_7fa8a7
mov edx, dword ptr ds:[LightsCache]
lea eax, [ecx + ecx*2]
lea eax, [eax + eax*8]
mov esi, dword ptr [edx + eax*4 + 068h]
lea eax, [edx + eax*4 + 068h]
mov edx, dword ptr [esp + 0Ch]
cmp esi, edx
je short loc_7fa8a7
mov dword ptr [eax], edx
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
push ecx
mov esi, dword ptr [eax]
push eax
call dword ptr [esi + 0D4h]
xor ecx, ecx
pop esi
test eax, eax
setge cl
mov eax, ecx
ret
loc_7fa8a7:
mov eax, 1
pop esi
ret
db 090h,090h
.text ends
end
