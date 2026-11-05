.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gRadarTextures:byte
extern sub_40c180:near
public _ZN6CRadar16RemoveMapSectionEii
public loc_584be3
.text segment byte public use32 'CODE'
_ZN6CRadar16RemoveMapSectionEii:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jl short loc_584be3
cmp ecx, 0Bh
jg short loc_584be3
mov eax, dword ptr [esp + 8]
test eax, eax
jl short loc_584be3
cmp eax, 0Bh
jg short loc_584be3
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
mov eax, dword ptr [eax*4 + gRadarTextures]
cmp eax, -1
je short loc_584be3
push eax
call near ptr sub_40c180
pop ecx
loc_584be3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
