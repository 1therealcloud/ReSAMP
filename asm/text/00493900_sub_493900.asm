.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts25GetActualScriptThingIndexEih:near
extern sub_493280:near
public sub_493900
public loc_493926
public loc_493929
public loc_493954
.text segment byte public use32 'CODE'
sub_493900:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
push 2
push eax
call near ptr _ZN11CTheScripts25GetActualScriptThingIndexEih
add esp, 8
test eax, eax
jl short loc_493954
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_493926
add ecx, 030h
jmp short loc_493929
loc_493926:
lea ecx, [edx + 4]
loc_493929:
mov edx, dword ptr [ecx]
mov dword ptr [esp], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 4], edx
push eax
lea edx, [esp + 4]
push edx
mov dword ptr [esp + 010h], ecx
call near ptr sub_493280
add esp, 8
test al, al
je short loc_493954
mov al, 1
add esp, 0Ch
ret
loc_493954:
xor al, al
add esp, 0Ch
ret
add byte ptr [eax - 06F6F6F70h], dl
.text ends
end
