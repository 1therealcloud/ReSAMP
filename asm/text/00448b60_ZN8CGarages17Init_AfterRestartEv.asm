.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEDoorAudioEntity5ResetEv:near
extern _ZN7CGarage16InitDoorsAtStartEv:near
extern _ZN8CGarages10NoRespraysE:byte
extern _ZN8CGarages10NumGaragesE:byte
extern unk_96abea:byte
extern unk_96acea:byte
extern unk_96c094:byte
public _ZN8CGarages17Init_AfterRestartEv
public loc_448b72
public loc_448b98
public loc_448bb0
public loc_448bc0
.text segment byte public use32 'CODE'
_ZN8CGarages17Init_AfterRestartEv:
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
push edi
xor edi, edi
test eax, eax
jbe short loc_448b98
push esi
mov esi, offset unk_96c094
loc_448b72:
mov al, byte ptr [esi + 3]
lea ecx, [esi - 04Ch]
mov byte ptr [esi], al
call near ptr _ZN7CGarage16InitDoorsAtStartEv
lea ecx, [esi + 4]
call near ptr _ZN18CAEDoorAudioEntity5ResetEv
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
inc edi
add esi, 0D8h
cmp edi, eax
jb short loc_448b72
pop esi
loc_448b98:
mov byte ptr ds:[_ZN8CGarages10NoRespraysE], 0
mov edx, offset unk_96abea
pop edi
jmp short loc_448bb0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_448bb0:
mov eax, edx
mov ecx, 014h
jmp short loc_448bc0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_448bc0:
mov word ptr [eax], 0
add eax, 0100h
dec ecx
jne short loc_448bc0
add edx, 040h
cmp edx, offset unk_96acea
jl short loc_448bb0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
