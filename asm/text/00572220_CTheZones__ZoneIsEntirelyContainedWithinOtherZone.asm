.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTheZones__ZoneIsEntirelyContainedWithinOtherZone
public loc_572267
.text segment byte public use32 'CODE'
CTheZones__ZoneIsEntirelyContainedWithinOtherZone:
mov eax, dword ptr [esp + 4]
mov dx, word ptr [eax + 010h]
mov ecx, dword ptr [esp + 8]
cmp dx, word ptr [ecx + 010h]
jl short loc_572267
mov dx, word ptr [eax + 016h]
cmp dx, word ptr [ecx + 016h]
jg short loc_572267
mov dx, word ptr [eax + 012h]
cmp dx, word ptr [ecx + 012h]
jl short loc_572267
mov dx, word ptr [eax + 018h]
cmp dx, word ptr [ecx + 018h]
jg short loc_572267
mov dx, word ptr [eax + 014h]
cmp dx, word ptr [ecx + 014h]
jl short loc_572267
mov ax, word ptr [eax + 01Ah]
cmp ax, word ptr [ecx + 01Ah]
jg short loc_572267
mov al, 1
ret
loc_572267:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
