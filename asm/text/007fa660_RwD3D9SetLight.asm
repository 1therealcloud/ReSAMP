.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern __rwD3D9LightsEqual:near
public _RwD3D9SetLight
public loc_7fa6ab
public loc_7fa6c0
public loc_7fa6d7
public loc_7fa6f1
public loc_7fa70d
public loc_7fa742
.text segment byte public use32 'CODE'
_RwD3D9SetLight:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr ds:[MaxNumLights]
cmp ebx, esi
push edi
jl short loc_7fa6f1
mov ecx, dword ptr ds:[LightsCache]
lea eax, [ebx + 1]
xor edi, edi
mov dword ptr ds:[MaxNumLights], eax
cmp ecx, edi
lea eax, [eax + eax*2]
push 01030411h
je short loc_7fa6ab
lea eax, [eax + eax*8]
shl eax, 2
push eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 013Ch]
add esp, 0Ch
jmp short loc_7fa6c0
loc_7fa6ab:
lea edx, [eax + eax*8]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 2
push edx
call dword ptr [eax + 0134h]
add esp, 8
loc_7fa6c0:
mov dword ptr ds:[LightsCache], eax
mov eax, dword ptr ds:[MaxNumLights]
cmp esi, eax
jge short loc_7fa70d
lea eax, [esi + esi*2]
lea eax, [eax + eax*8]
shl eax, 2
loc_7fa6d7:
mov ecx, dword ptr ds:[LightsCache]
inc esi
mov dword ptr [eax + ecx*1 + 068h], edi
mov ecx, dword ptr ds:[MaxNumLights]
add eax, 06Ch
cmp esi, ecx
jl short loc_7fa6d7
jmp short loc_7fa70d
loc_7fa6f1:
lea eax, [ebx + ebx*2]
lea edx, [eax + eax*8]
mov eax, dword ptr ds:[LightsCache]
lea ecx, [eax + edx*4]
push ecx
push ebp
call near ptr __rwD3D9LightsEqual
add esp, 8
test eax, eax
jne short loc_7fa742
loc_7fa70d:
lea eax, [ebx + ebx*2]
mov ecx, 01Ah
mov esi, ebp
push ebp
lea edx, [eax + eax*8]
mov eax, dword ptr ds:[LightsCache]
push ebx
lea edi, [eax + edx*4]
rep movsd
mov eax, dword ptr ds:[__RwD3DDevice]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0CCh]
xor edx, edx
pop edi
test eax, eax
setge dl
pop esi
pop ebp
mov eax, edx
pop ebx
ret
loc_7fa742:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
