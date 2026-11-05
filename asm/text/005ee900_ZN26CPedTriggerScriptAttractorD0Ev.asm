.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN26CPedTriggerScriptAttractorD2Ev:near
extern _ZN6CPools20ms_pPedAttractorPoolE:byte
public _ZN26CPedTriggerScriptAttractorD0Ev
public loc_5ee945
public loc_5ee947
.text segment byte public use32 'CODE'
_ZN26CPedTriggerScriptAttractorD0Ev:
push esi
push edi
mov edi, ecx
call near ptr _ZN26CPedTriggerScriptAttractorD2Ev
test byte ptr [esp + 0Ch], 1
je short loc_5ee945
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
jge short loc_5ee947
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_5ee945:
mov eax, edi
loc_5ee947:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
