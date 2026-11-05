.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
public _RwD3D9GetLight
public loc_7fa84d
.text segment byte public use32 'CODE'
_RwD3D9GetLight:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[MaxNumLights]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp eax, ecx
jge short loc_7fa84d
mov ecx, dword ptr ds:[LightsCache]
lea eax, [eax + eax*2]
push esi
lea eax, [eax + eax*8]
lea esi, [ecx + eax*4]
mov ecx, 01Ah
rep movsd
pop esi
pop edi
ret
loc_7fa84d:
mov ecx, 01Ah
xor eax, eax
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
