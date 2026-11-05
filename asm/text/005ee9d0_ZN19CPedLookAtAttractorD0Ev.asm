.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedLookAtAttractorD2Ev:near
extern _ZN6CPools20ms_pPedAttractorPoolE:byte
public _ZN19CPedLookAtAttractorD0Ev
public loc_5eea15
public loc_5eea17
.text segment byte public use32 'CODE'
_ZN19CPedLookAtAttractorD0Ev:
push esi
push edi
mov edi, ecx
call near ptr _ZN19CPedLookAtAttractorD2Ev
test byte ptr [esp + 0Ch], 1
je short loc_5eea15
mov esi, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
mov edx, dword ptr [esi]
mov ecx, edi
sub ecx, edx
mov eax, 05397829Dh
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
mov eax, edi
jge short loc_5eea17
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_5eea15:
mov eax, edi
loc_5eea17:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
