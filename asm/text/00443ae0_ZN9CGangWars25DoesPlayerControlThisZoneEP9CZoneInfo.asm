.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CGangWars25DoesPlayerControlThisZoneEP9CZoneInfo
public loc_443afc
.text segment byte public use32 'CODE'
_ZN9CGangWars25DoesPlayerControlThisZoneEP9CZoneInfo:
mov eax, dword ptr [esp + 4]
movzx ecx, byte ptr [eax + 1]
test ecx, ecx
je short loc_443afc
movzx edx, byte ptr [eax + 2]
movzx eax, byte ptr [eax]
add edx, eax
cmp ecx, edx
jl short loc_443afc
mov al, 1
ret
loc_443afc:
xor al, al
ret
db 090h
.text ends
end
