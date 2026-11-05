.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba1dff:byte
extern unk_ba373b:byte
public _ZN9CTheZones27InitZonesPopulationSettingsEv
public loc_5720e0
.text segment byte public use32 'CODE'
_ZN9CTheZones27InitZonesPopulationSettingsEv:
push ebx
push esi
mov eax, offset unk_ba1dff
mov dl, 0Fh
xor cl, cl
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5720e0:
mov bl, byte ptr [eax]
and bl, 0E5h
or bl, 5
mov byte ptr [eax], bl
or byte ptr [eax + 1], dl
mov byte ptr [eax - 5], cl
xor esi, esi
lea edi, [eax - 0Fh]
mov dword ptr [edi], esi
mov dword ptr [edi + 4], esi
mov word ptr [edi + 8], si
and byte ptr [eax], 01Fh
add eax, 011h
cmp eax, offset unk_ba373b
jl short loc_5720e0
pop edi
pop esi
pop ebx
ret
db 090h
.text ends
end
