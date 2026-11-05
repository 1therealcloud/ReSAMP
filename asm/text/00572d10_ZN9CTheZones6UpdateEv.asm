.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTheZones__TimerFlags:byte
extern CTheZones__UpdateTimer:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CTheZones24SetCurrentZoneAsUnlockedEv:near
public _ZN9CTheZones6UpdateEv
public loc_572d3d
public loc_572d66
public loc_572d6b
.text segment byte public use32 'CODE'
_ZN9CTheZones6UpdateEv:
mov al, byte ptr ds:[CTheZones__TimerFlags]
mov ecx, 1
db 084h,0C1h ; test cl, al
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jne short loc_572d3d
mov edx, dword ptr ds:[CTheZones__TimerFlags]
or edx, ecx
lea ecx, [eax - 01388h]
mov dword ptr ds:[CTheZones__TimerFlags], edx
mov dword ptr ds:[CTheZones__UpdateTimer], ecx
loc_572d3d:
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
test ecx, ecx
jne short loc_572d66
sub eax, dword ptr ds:[CTheZones__UpdateTimer]
cmp eax, 01388h
jbe short loc_572d6b
call near ptr _ZN9CTheZones24SetCurrentZoneAsUnlockedEv
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[CTheZones__UpdateTimer], edx
ret
loc_572d66:
mov dword ptr ds:[CTheZones__UpdateTimer], eax
loc_572d6b:
ret
db 090h,090h,090h,090h
.text ends
end
