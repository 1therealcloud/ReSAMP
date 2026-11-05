.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern gRadarTextures:byte
public _ZN6CRadar17RequestMapSectionEii
public loc_584b5e
public loc_584b68
public loc_584b6a
public loc_584ba3
.text segment byte public use32 'CODE'
_ZN6CRadar17RequestMapSectionEii:
mov eax, dword ptr [esp + 4]
xor dl, dl
test eax, eax
jge short loc_584b5e
xor eax, eax
jmp short loc_584b68
loc_584b5e:
cmp eax, 0Bh
jle short loc_584b6a
mov eax, 0Bh
loc_584b68:
mov dl, 1
loc_584b6a:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jl short loc_584ba3
cmp ecx, 0Bh
jg short loc_584ba3
test dl, dl
jne short loc_584ba3
lea ecx, [ecx + ecx*2]
lea eax, [eax + ecx*4]
mov eax, dword ptr [eax*4 + gRadarTextures]
cmp eax, -1
je short loc_584ba3
add eax, 04E20h
mov dword ptr [esp + 8], 0Ah
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CStreaming12RequestModelEii
loc_584ba3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
