.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_5DEE40
public loc_5dee59
public loc_5dee7e
public loc_5deec2
.text segment byte public use32 'CODE'
_sub_5DEE40:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0748h]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jb short loc_5dee59
mov al, byte ptr [esp + 010h]
test al, al
je short loc_5deec2
loc_5dee59:
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFFF7h
or ecx, 4
push edi
lea edi, [esi + 0738h]
mov dword ptr [esi + 046Ch], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5dee7e
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5dee7e:
mov ecx, dword ptr [esp + 0Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esi + 0530h]
cmp eax, 032h
mov dword ptr [esi + 073Ch], 0497423F0h
mov dword ptr [esi + 0748h], 0
pop edi
je short loc_5deec2
cmp eax, 03Ah
je short loc_5deec2
test dword ptr [esi + 046Ch], 04000000h
jne short loc_5deec2
and dword ptr [esi + 0528h], 0FFFFFFFDh
loc_5deec2:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
