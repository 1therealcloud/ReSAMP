.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
public __rwD3D9ForceLight
public loc_7fa796
public loc_7fa7ab
public loc_7fa7c2
public loc_7fa7da
.text segment byte public use32 'CODE'
__rwD3D9ForceLight:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr ds:[MaxNumLights]
cmp ebx, esi
push edi
jl short loc_7fa7da
mov ecx, dword ptr ds:[LightsCache]
lea eax, [ebx + 1]
xor edi, edi
mov dword ptr ds:[MaxNumLights], eax
cmp ecx, edi
lea eax, [eax + eax*2]
push 01030411h
je short loc_7fa796
lea eax, [eax + eax*8]
shl eax, 2
push eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 013Ch]
add esp, 0Ch
jmp short loc_7fa7ab
loc_7fa796:
lea edx, [eax + eax*8]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 2
push edx
call dword ptr [eax + 0134h]
add esp, 8
loc_7fa7ab:
mov dword ptr ds:[LightsCache], eax
mov eax, dword ptr ds:[MaxNumLights]
cmp esi, eax
jge short loc_7fa7da
lea eax, [esi + esi*2]
lea eax, [eax + eax*8]
shl eax, 2
loc_7fa7c2:
mov ecx, dword ptr ds:[LightsCache]
inc esi
mov dword ptr [eax + ecx*1 + 068h], edi
mov ecx, dword ptr ds:[MaxNumLights]
add eax, 06Ch
cmp esi, ecx
jl short loc_7fa7c2
loc_7fa7da:
lea eax, [ebx + ebx*2]
mov ecx, 01Ah
lea edx, [eax + eax*8]
mov eax, dword ptr ds:[LightsCache]
lea edi, [eax + edx*4]
mov eax, dword ptr [esp + 014h]
mov esi, eax
push eax
rep movsd
mov ecx, dword ptr ds:[__RwD3DDevice]
push ebx
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 0CCh]
xor ecx, ecx
pop edi
test eax, eax
setge cl
pop esi
mov eax, ecx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
