.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedIntelligence__initDefaultDecisionMaker:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZN19CPedGroupMembership12RemoveMemberEi
public loc_5f80ea
public loc_5f814a
public loc_5f8174
.text segment byte public use32 'CODE'
_ZN19CPedGroupMembership12RemoveMemberEi:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + eax*4 + 4]
test ecx, ecx
lea esi, [edi + eax*4 + 4]
je short loc_5f80ea
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5f80ea:
mov ecx, dword ptr [esi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_5f8174
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 0474h]
test ch, 020h
je short loc_5f814a
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 4]
sub eax, edx
mov edx, eax
mov eax, 041EE7CA7h
imul edx
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
push eax
push 2
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 0474h]
add esp, 8
and ecx, 0FFFFDFFFh
mov dword ptr [eax + 0474h], ecx
loc_5f814a:
mov ecx, dword ptr [esi]
mov ecx, dword ptr [ecx + 047Ch]
call near ptr CPedIntelligence__initDefaultDecisionMaker
mov eax, dword ptr [edi + 020h]
test eax, eax
je short loc_5f8174
mov ecx, dword ptr [eax + 0480h]
test ecx, ecx
je short loc_5f8174
mov eax, dword ptr [esi]
or dword ptr [eax + 0470h], 0100000h
loc_5f8174:
pop edi
mov dword ptr [esi], 0
pop esi
ret 4
db 090h
.text ends
end
